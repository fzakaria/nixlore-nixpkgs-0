From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Fri, 14 Aug 2026 02:03:27 +0000
Message-ID: <552327.c5288565224@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5288565224
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `environment.sessionVariables.LD_LIBRARY_PATH = [ "${pkgs.kdePackages.oxygen.qt5}/lib" ]` as a temporary workaround
