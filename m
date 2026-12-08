From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.12
Date: Tue, 08 Dec 2026 10:48:52 +0000
Message-ID: <597161.c7514525802@nixpkgs.nixlore.dev>
In-Reply-To: <597161@nixpkgs.nixlore.dev>
References: <597161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597161#issuecomment-7514525802
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks both! @naderhaj remove `mainProgram` and thanks for testing. @coolcuber as naderhaj said, z must be sourced, so `bin/` entry would not work as a command. The script stays in `script/z/` and added a `longDescription` shows how to source it.
