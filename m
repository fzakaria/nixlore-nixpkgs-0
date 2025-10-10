From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 14:39:24 +0000
Message-ID: <450570.c3390529235@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3390529235
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per my previous comment, there was a specific reason already in the initial PR summary. Do you disagree?

Yes, I disagree. "CMake 3 is still useful for a lot of software." is not a *specific* reason. On the contrary it is about as unspecific as one could think. Once you hit a package that can't be made to work with CMake 4, because it actually relies on older features - *then* there is a *specific* reason.
