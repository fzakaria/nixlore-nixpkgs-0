From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: (Aarch64) enable to remove -device virtio-gpu-pci
Date: Tue, 02 Jun 2026 21:35:42 +0000
Message-ID: <527160.c4607203907@nixpkgs.nixlore.dev>
In-Reply-To: <527160@nixpkgs.nixlore.dev>
References: <527160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527160#issuecomment-4607203907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting suggestion @Patryk27 . I agree as for the `virtioGpuPci` naming, but I'm not sure it makes sense to allow a user to simply enable it for virtualization of e.g x86_64-linux hosts. I slightly tend to prefer making the option a no-op for x86_64-linux. What do you think?
