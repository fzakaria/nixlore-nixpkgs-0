From: "HarryPeach" <HarryPeach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: docker-in-docker fails on Linux Kernel (6.17)
Date: Mon, 10 Nov 2025 16:06:20 +0000
Message-ID: <451967.c3512604089@nixpkgs.nixlore.dev>
In-Reply-To: <451967@nixpkgs.nixlore.dev>
References: <451967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451967#issuecomment-3512604089
X-GitHub-Login: HarryPeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been a problem on Fedora too:
https://discussion.fedoraproject.org/t/heads-up-docker-and-f43/161706

Will attempt to build a custom kernel with the changes they made here:
https://src.fedoraproject.org/rpms/kernel/c/4fa1fe4ba68d65a69b8943f3e0af26341005ef86?branch=rawhide
