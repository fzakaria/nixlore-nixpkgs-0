From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wechat-uos
Date: Tue, 04 Nov 2025 03:13:52 +0000
Message-ID: <458010.c3483594346@nixpkgs.nixlore.dev>
In-Reply-To: <458010@nixpkgs.nixlore.dev>
References: <458010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458010#issuecomment-3483594346
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this:
```
$ nix-prefetch-url https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_4.0.1.12_amd64.deb
error: unable to download 'https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_4.0.1.12_amd64.deb': HTTP error 403

       response body:

       <!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN"><html><head><title>403 Forbidden</title></head><body><h1>403 Forbidden</h1><p>You don't have permission to access the URL on this server.</p><p>denied by UA ACL = not in whitelist</p><hr/>Powered by Tengine <br/>CDN Request Id: eeeeeeeeeeeeeeeeeeeeeeeeee</body></html>
```
