From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Tue, 09 Dec 2025 20:17:13 +0000
Message-ID: <450675.c3634095450@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#issuecomment-3634095450
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SigmaSquadron  What do you prefer here? 

As long as everything related to Cloud Hypervisor is gated behind `if` statements in the default OVMF derivation I don't really care what approach is used here.

That said, a generic builder is more difficult to migrate to the `by-name` format, so either duplicating code or adding CH-specific flags in the default OVMF gated behind an override-able attribute is what I would prefer.
