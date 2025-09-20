From: "timoreo22" <timoreo22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix obj being copied to output
Date: Sat, 20 Sep 2025 09:17:12 +0000
Message-ID: <444385.c3314836020@nixpkgs.nixlore.dev>
In-Reply-To: <444385@nixpkgs.nixlore.dev>
References: <444385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444385#issuecomment-3314836020
X-GitHub-Login: timoreo22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to `redirect_build_objects` on 4.5 and up, the option does correctly remove the files from the bin folder
