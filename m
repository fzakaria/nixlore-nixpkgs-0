From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add missing dependencies for old editors
Date: Tue, 28 Oct 2025 14:29:43 +0000
Message-ID: <456458.c3456797488@nixpkgs.nixlore.dev>
In-Reply-To: <456458@nixpkgs.nixlore.dev>
References: <456458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456458#issuecomment-3456797488
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These libraries were originally removed due to gconf being broken and breaking unityhub as a result. I'm a bit hesitant to re-add them, I'm not sure what the policy on gconf is anymore... #39976 #413845

If we do readd them, consider maybe reverting this commit 3eb2467926ff0a2eb980965f8a286f7c444c7739 to keep the libraries separate
