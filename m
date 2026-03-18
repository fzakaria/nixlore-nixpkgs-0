From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buku 5.1: bukuserver fails with "No module named 'flask_admin.theme'"
Date: Wed, 18 Mar 2026 12:59:36 +0000
Message-ID: <489688.c4082341922@nixpkgs.nixlore.dev>
In-Reply-To: <489688@nixpkgs.nixlore.dev>
References: <489688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489688#issuecomment-4082341922
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm holding it wrong, but it seems to fail differently with your workaround:
```
Mar 18 13:57:11 bukuserver[1026574]:   File "/nix/store/9xd2399a8bp61d70vmy3f191nb0494bd-buku-5.0/lib/python3.13/site-packages/bukuserver/server.py", line 149, in create_app
Mar 18 13:57:11 bukuserver[1026574]:     admin = Admin(
Mar 18 13:57:11 bukuserver[1026574]:         app, name='buku server', template_mode='bootstrap3',
Mar 18 13:57:11 bukuserver[1026574]:     ...<2 lines>...
Mar 18 13:57:11 bukuserver[1026574]:         )
Mar 18 13:57:11 bukuserver[1026574]:     )
Mar 18 13:57:11 bukuserver[1026574]: TypeError: Admin.__init__() got an unexpected keyword argument 'template_mode'
```
