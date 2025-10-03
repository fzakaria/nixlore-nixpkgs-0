From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2025-10-02
Date: Fri, 03 Oct 2025 10:02:26 +0000
Message-ID: <448034.c3365112319@nixpkgs.nixlore.dev>
In-Reply-To: <448034@nixpkgs.nixlore.dev>
References: <448034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448034#issuecomment-3365112319
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the ambiguity, let me clarify.

What I meant is that this PR is fixing a critical issue with XE driver (https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/6239) in kernel 6.16.9. The problematic commit has been reverted in 6.16.10.
