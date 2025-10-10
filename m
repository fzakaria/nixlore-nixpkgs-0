From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 14:15:47 +0000
Message-ID: <450570.r3323850357@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#pullrequestreview-3323850357
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

cmake 4 is explicitly not compatible with cmake 3. so we should package cmake 3 as long as anything within nixpkgs is using it.

**EDIT**:

> To be clear: The update to CMake 4 is not actually breaking.

You're talking about **de facto** compatibility. I'm talking about compatibility with existing files. The proposed fix - reaching into source packages to patch cmake files - is not reasonable to expect from maintainers. Especially on such a large scale, on such a short - forced - time frame.

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
