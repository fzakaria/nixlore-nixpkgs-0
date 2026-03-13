From: "woodsb02" <woodsb02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nixos/podman: fix starting unprivileged containers with sdnotify=conmon
Date: Fri, 13 Mar 2026 08:25:51 +0000
Message-ID: <483309.c4053540620@nixpkgs.nixlore.dev>
In-Reply-To: <483309@nixpkgs.nixlore.dev>
References: <483309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483309#issuecomment-4053540620
X-GitHub-Login: woodsb02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @saschagrunert and @vdemeester - could you please consider this backport request, as the issue fixed by this PR prevents rootless podman from being able to be used in NixOS-25.11?
