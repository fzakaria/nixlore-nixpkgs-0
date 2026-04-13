From: "robbie-cahill" <robbie-cahill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easyeffects: QLocalSocket Device Does Not Open
Date: Mon, 13 Apr 2026 01:30:42 +0000
Message-ID: <500246.c4233244034@nixpkgs.nixlore.dev>
In-Reply-To: <500246@nixpkgs.nixlore.dev>
References: <500246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500246#issuecomment-4233244034
X-GitHub-Login: robbie-cahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue in the latest `nixpkgs-unstable` (upgraded yesterday). I did the workaround mentioned in the other ticket
```
sudo rm /tmp/easyeffects.lock
```

Which fixed it for me.
