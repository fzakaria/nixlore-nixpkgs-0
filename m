From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.9.0 -> 1.10.0
Date: Thu, 13 Nov 2025 05:43:38 +0000
Message-ID: <461152.c3525541087@nixpkgs.nixlore.dev>
In-Reply-To: <461152@nixpkgs.nixlore.dev>
References: <461152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461152#issuecomment-3525541087
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For darwin, there is a breaking change. If that is a breaking change for users (I am not a darwin user so I am not sure), we need to:
> 
>     * postpone the merge according to the 25.11 [release schedule](https://www.github.com/NixOS/nixpkgs/issues/443568)
> 
>     * mention the breaking change in "Nixpkgs Release Notes" following the PR template
>       > Package update: when the change is major or breaking.
It is pseudo breaking as long as people use the darwinDriver output it's no difference for the user, if people are not, then yes it is breaking
