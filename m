From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] libsecret: 0.21.7 -> 0.21.8.2
Date: Tue, 06 Oct 2026 12:16:21 +0000
Message-ID: <567817.c6016029023@nixpkgs.nixlore.dev>
In-Reply-To: <567817@nixpkgs.nixlore.dev>
References: <567817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567817#issuecomment-6016029023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke libsecret build on *-darwin.  Log: https://hydra.nixos.org/build/347567515/step/2/log
/cc PR https://github.com/NixOS/nixpkgs/pull/568258
(I verified that reverting would fix the build.)
