From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Mon, 08 Sep 2025 15:06:26 +0000
Message-ID: <436754.c3266760632@nixpkgs.nixlore.dev>
In-Reply-To: <436754@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#issuecomment-3266760632
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here:
```
prek>           4 │+----- stderr -----
prek>           5 │+error: Failed to install hook `python3`
prek>           6 │+  caused by: Failed to install uv
prek>           7 │+  caused by: error sending request for url (https://pypi.org/pypi/uv/0.8.14/json)
prek>           8 │+  caused by: client error (Connect)
prek>           9 │+  caused by: dns error
prek>          10 │+  caused by: failed to lookup address information: nodename nor servname provided, or not known
```
Looks like its trying to do a network lookup. Will have to disable those tests.
