From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: help() doesn't work without manually setting pager
Date: Tue, 13 Oct 2026 23:05:13 +0000
Message-ID: <573778.c6157072896@nixpkgs.nixlore.dev>
In-Reply-To: <573778@nixpkgs.nixlore.dev>
References: <573778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573778#issuecomment-6157072896
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the cause. The defaults are set by the R project, we don't manage them in nixpkgs.
