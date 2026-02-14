From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no callPackage with by-name paths
Date: Sat, 14 Feb 2026 06:15:53 +0000
Message-ID: <489120.c3901214899@nixpkgs.nixlore.dev>
In-Reply-To: <489120@nixpkgs.nixlore.dev>
References: <489120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489120#issuecomment-3901214899
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isabelle-components` isn't something that would manually be called by the by-name path I believe? I may be wrong, but it's specifically a package set, just not located somewhere like pkgs/top-level. Should we move it there, or is it good where it is?
