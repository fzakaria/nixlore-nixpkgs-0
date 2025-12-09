From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Tue, 09 Dec 2025 12:42:49 +0000
Message-ID: <450675.c3632075426@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#issuecomment-3632075426
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've reviewed this by comparing the diff between it and it looks reasonable. There is now a lot of stuff duplicated (more than I realised), so it could also be worth considering a middle ground approach. A shared generic.nix called by two different packages, for example.
> 
> That's really up to the maintainers of the OVMF package, I think. Would they like to also benefit from generic improvements made by maintainers of the Cloud Hypervisor OVMF package, at the expense of having to make sure their own generic changes don't break CH?

@SigmaSquadron  What do you prefer here?
