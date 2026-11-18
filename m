From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_10 init
Date: Wed, 18 Nov 2026 15:32:57 +0000
Message-ID: <578136.c6983195205@nixpkgs.nixlore.dev>
In-Reply-To: <578136@nixpkgs.nixlore.dev>
References: <578136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578136#issuecomment-6983195205
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately no. This PR just introduces the changes needed to make github PR's on a 10/10.1/10.2 release reviewable without requiring reviews to checkout the code locally. From what I understand of the limits of github's file renaming detection: a change like this needs to land first (creating duplicates of /7 in /10) so a following PR can show a change diff that only includes the changes between a 7.2.4 version of a package and 10.x version. Without this you get a PR where every file in /10 is new and no changes are highlighted.  

#579514 kinda does something similar with creating a `rocmPackages_10` without consideration for the reviewer and then goes on to do an approximation of a 10.1 bump through a random assortment of stacked PR's. 579514 also should (as of this moment) register a conflict with changes already on master but doesn't in the github UI.
