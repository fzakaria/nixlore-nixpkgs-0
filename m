From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Thu, 02 Nov 2017 11:52:11 +0000
Message-ID: <30723.c341398242@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-341398242
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo there is one more issue without skopeo - approach with `docker pull` does not work with corporate proxy. So, as a workaround I needed to revive your skopeo version to build my image. Even though in this case sha256 of an image I needed to pull using skopeo is different (it is most likely the issue), it was not critical in my scenario when I needed to build my image based on alpine in this case.
