From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita-unwrapped: 6.0.4.1 -> 6.0.5.1
Date: Fri, 04 Dec 2026 00:20:03 +0000
Message-ID: <595316.c7396657275@nixpkgs.nixlore.dev>
In-Reply-To: <595316@nixpkgs.nixlore.dev>
References: <595316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595316#issuecomment-7396657275
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🫤 upstream silently released 6.0.5.1 "patch release" and removed 6.0.5 source code tarball from mirror

In the past we also had occasional hash mismatch because of KDE mirror issues, or they replaced source code in-place like this. Let's switch to `fetchFromGitLab` and git revision tag to keep the builds reproducible going forward

Built and tested again
