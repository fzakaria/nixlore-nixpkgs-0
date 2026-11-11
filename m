From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: enable __structuredAttrs
Date: Wed, 11 Nov 2026 13:37:39 +0000
Message-ID: <571136.c6797330099@nixpkgs.nixlore.dev>
In-Reply-To: <571136@nixpkgs.nixlore.dev>
References: <571136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571136#issuecomment-6797330099
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure is sandbox related, building with sandbox off works and hydra apparently builds without one for darwin. However, the dependency changes are seemingly unnecessary, it builds fine with forced deps (rebased) but without adding any additional libraries. 

This now just keeps the structuredAttrs part as the usual prep for enabling it by default. I also removed the unnecessary `OPENSSL_NO_VENDOR` that's set by default now.
