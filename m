From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Mon, 15 Sep 2025 16:25:45 +0000
Message-ID: <439074.c3292989488@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3292989488
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the previous backport in https://github.com/NixOS/nixpkgs/pull/438385 with new commits. Please take a look.
@vcunat This change only adds a field to meta, it doesn't change anything else about how packages are being handled, so it is safe to backport it to 25.05. The idea is to start using it with current release and gather as much feedback as possible.
