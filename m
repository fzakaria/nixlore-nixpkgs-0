From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 06 Oct 2025 00:25:46 +0000
Message-ID: <445120.c3369559613@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#issuecomment-3369559613
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify the status of this PR, as far as I've spotted the only blocker here is build failures for Darwin (as described in the comment on [this line](https://github.com/NixOS/nixpkgs/pull/445120/files#diff-2e504986f8b7b2f8928b7fa95e9791ac63ecd67caa95b6b2ff2d38c4ec70deedR101)).
