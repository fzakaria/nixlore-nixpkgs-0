From: "Gorgeous-Patrick" <Gorgeous-Patrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charcoal: init at 0.3.2
Date: Tue, 19 May 2026 01:24:38 +0000
Message-ID: <493881.c4483639833@nixpkgs.nixlore.dev>
In-Reply-To: <493881@nixpkgs.nixlore.dev>
References: <493881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493881#issuecomment-4483639833
X-GitHub-Login: Gorgeous-Patrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should squash the fixes and formats down into the `init` commit. Builds and diff looks good, though.

I will do that later. Busy these days.


> Also, does the program require being wrapped with `didyoumean`? I didn't see anything about out in the upstream repo. It seems like it makes it easier to use certainly but I wonder if it should default.

It is not required. didyoumean is a recommended dependency of the software that tries to guess the possible input word (it is a dictionary btw).
