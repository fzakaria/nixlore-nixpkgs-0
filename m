From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Fri, 27 Oct 2017 07:36:05 +0000
Message-ID: <30723.c339896620@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-339896620
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst It seems this has been disappeared when we have switched from curl to docker pull (inside a VM) to pull images.
I'm working on using Skopeo to fetch images but there are still some problems that I have to solve (this is why some commits have been reverted).
If I bring back skopeo to pull image, I will ping you regarding private repo stuffs.
