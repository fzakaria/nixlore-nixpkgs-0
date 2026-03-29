From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Sun, 29 Mar 2026 21:53:32 +0000
Message-ID: <504812.c4151162550@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151162550
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this not an option that we are removing?

> It brings the user much closer to the place where the error is actually happening, plus it tells them exactly where to look for the kernel modules that are available

I don't think the error is helpful for the user. They do not need to look for other kernel modules that are available, because they don't need to make any changes other than removing the option at some point.
