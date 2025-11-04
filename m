From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wechat-uos
Date: Tue, 04 Nov 2025 03:22:46 +0000
Message-ID: <458010.c3483607514@nixpkgs.nixlore.dev>
In-Reply-To: <458010@nixpkgs.nixlore.dev>
References: <458010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458010#issuecomment-3483607514
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need another prefix:
```
$ nix-prefetch-url https://archive2.kylinos.cn/DEB/KYLIN_DEB/pool/all/com.tencent.wechat_4.0.1.12_amd64.deb
error: unable to download 'https://archive2.kylinos.cn/DEB/KYLIN_DEB/pool/all/com.tencent.wechat_4.0.1.12_amd64.deb': HTTP error 404

       response body:

       kylin archive service 2
```
