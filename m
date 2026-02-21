From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] inetutils: switch to finalAttrs
Date: Sat, 21 Feb 2026 13:09:35 +0000
Message-ID: <492765.c3938756300@nixpkgs.nixlore.dev>
In-Reply-To: <492765@nixpkgs.nixlore.dev>
References: <492765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492765#issuecomment-3938756300
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the github-actions bot; the diff is due to 25.11 using `pname` as opposed to the hardcoded `inetutils` string for which the patch was written.
This is fine as far as I can tell.
