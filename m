From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Thu, 02 Apr 2026 18:02:40 +0000
Message-ID: <505852.c4179535734@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#issuecomment-4179535734
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a question for the experts. Kicad's eeschema utility tries to write to the home directory, and when that fails, it blows up. In a downstream derivation I've been setting `KICAD_HOME` to a temporary directory. I'm wondering if that should be done in the `kibot` derivation in this PR, or if it should be up to downstream users to deal with that
