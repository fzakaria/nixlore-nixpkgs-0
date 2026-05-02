From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: add 'extraConfig' option
Date: Sat, 02 May 2026 17:09:06 +0000
Message-ID: <507312.r4215288829@nixpkgs.nixlore.dev>
In-Reply-To: <507312@nixpkgs.nixlore.dev>
References: <507312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507312#pullrequestreview-4215288829
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran the unit tests again, and they pass now.

Regarding the addition of assertions, I believe the new concatenation method is applicable to both the server and client sides, so there is no need to add `extraConfig` here.

There should be no other issues, but I don't have permission to merge. You need to find another member with the necessary permissions to proceed with the next steps.

Reviewed-by: zaldnoay <zaldnoay@users.noreply.github.com>
