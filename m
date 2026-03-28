From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mppenc: init at 1.16
Date: Sat, 28 Mar 2026 10:35:59 +0000
Message-ID: <503190.c4147818776@nixpkgs.nixlore.dev>
In-Reply-To: <503190@nixpkgs.nixlore.dev>
References: <503190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503190#issuecomment-4147818776
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So looks like unfortunately this software's upstream has been stopped updating and there some stuff like writing double to float ptrs will cause segfaulting. I think this PR should be closed.
