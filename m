From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3-25
Date: Sun, 22 Mar 2026 09:15:48 +0000
Message-ID: <502073.c4105867966@nixpkgs.nixlore.dev>
In-Reply-To: <502073@nixpkgs.nixlore.dev>
References: <502073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502073#issuecomment-4105867966
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these lines read the current config. which is impossible to read from /etc/openvpn3/netcfg.json ?
```json
{
"dco": true,
"systemd_resolved": false
}
```
well, maybe I overreacted with "in the future" :). but I stand by my opinion about how to fix it :)
at least my method does not conflict with yours and I can apply (and applied) my own.
