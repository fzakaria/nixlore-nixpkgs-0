From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 25.6.1 -> 25.8
Date: Tue, 26 Aug 2025 16:47:36 +0000
Message-ID: <432804.c3224971294@nixpkgs.nixlore.dev>
In-Reply-To: <432804@nixpkgs.nixlore.dev>
References: <432804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432804#issuecomment-3224971294
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey why was `services.wivrn.extraPackages` removed? Wouldn't removing this result in the NVENC compatibility breaking as it can't find the NVIDIA package (which is what I'm using to ensure it works with NVENC)? 👀
