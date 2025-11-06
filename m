From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: patch out segfault from overoptimization on darwin
Date: Thu, 06 Nov 2025 16:12:36 +0000
Message-ID: <459044.c3498117839@nixpkgs.nixlore.dev>
In-Reply-To: <459044@nixpkgs.nixlore.dev>
References: <459044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459044#issuecomment-3498117839
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay with the benefit of fresh eyes I agree, the existing code is semantically wrong. That means that I only see one reason to conditionalize it, and that's to avoid rebuilds, but 11–100 seems reasonable.
