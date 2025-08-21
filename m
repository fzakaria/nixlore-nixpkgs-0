From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trimmomatic: 0.39 -> 0.40
Date: Thu, 21 Aug 2025 10:57:37 +0000
Message-ID: <435542.c3210046341@nixpkgs.nixlore.dev>
In-Reply-To: <435542@nixpkgs.nixlore.dev>
References: <435542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435542#issuecomment-3210046341
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream [clarified the licensing](https://github.com/usadellab/Trimmomatic/blob/main/LICENSE#L1-L2) of illumina adapter files: 

> The license does NOT apply to the sequence of the Illumina sequences contained in the software.
> THE ILLUMINA sequences (adapters) etc REMAIN COPYRIGHTED and owned by Illumina and are used in trimmomatic by permission.

I'm not a lawyer, but I guess that's still OK to package them as part of the nixpkgs distribution of trimmomatic. If not, I'll have to remove them, or mark it as non-free. Let me know pls.
