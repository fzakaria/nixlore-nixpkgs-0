From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Sat, 20 Jun 2026 10:19:12 +0000
Message-ID: <533428.c4757319802@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#issuecomment-4757319802
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. To some degree that could imply that apparmor was not functioning correctly before, as that technically is correct behaviour I think.

I only ran the apparmor and audit tests to make sure it was not catastrophically broken, and because I have not written any new tests for this yet.

I will go ahead and get to debugging whatever this issue is.
