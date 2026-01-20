From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 18:33:48 +0000
Message-ID: <479581.c3774363725@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3774363725
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will continue using Lima via Nix for my personal use, but I’ve decided to step down as a maintainer for the following reasons:

- **Changing environment**
  
  I focus primarily on Linux, and I am planning to phase out my only old slow macOS device (x86_64-darwin).
  
  Since the majority of Lima users are still on macOS for [historical](https://github.com/NixOS/nixpkgs/blob/eabc38219184cc3e04a974fe31857d8e0eac098d/pkgs/applications/virtualization/lima/default.nix#L50) reasons, this change would eventually make it difficult to perform even the limited manual testing I’ve done so far for the most common use case.

- **Gap between nixpkgs and local fork**
  
  The [PR](https://github.com/NixOS/nixpkgs/pull/461178) for Lima 2.x has been pending for over two months without any requested changes or approvals.
  
  I understand this is not uncommon in nixpkgs, but it is difficult to maintain the package when there is such a gap, including a major version difference, between the official nixpkgs and what I actually use. I cannot stay motivated to maintain the package definition that I cannot use myself in the end.

- **Requests from users**
  
  In addition to several inquiries on nixpkgs, I have recently received a direct email from a user asking me to update the package to 2.x as soon as possible.
