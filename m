From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS CCA Message smf_s6b denial of service
Date: Wed, 09 Sep 2026 22:34:35 +0000
Message-ID: <504461.c5609659970@nixpkgs.nixlore.dev>
In-Reply-To: <504461@nixpkgs.nixlore.dev>
References: <504461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504461#issuecomment-5609659970
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not fixed in 2.8.0 (the current version in nixpkgs) but it is fixed on open5gs master (5c5f3249b guards the `fd_msg_sess_get()` result in `smf_gx_cca_cb`). can keep this open until the commit is in a release, and i'm gonna ask about it upstream
