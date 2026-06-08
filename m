From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: no local dashboard
Date: Mon, 08 Jun 2026 13:49:34 +0000
Message-ID: <527521.c4649645203@nixpkgs.nixlore.dev>
In-Reply-To: <527521@nixpkgs.nixlore.dev>
References: <527521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527521#issuecomment-4649645203
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks feasible based on the CMake files: https://github.com/search?q=repo%3Anetdata%2Fnetdata%20ENABLE_DASHBOARD&type=code.

Feel free to submit a PR that manually copies the dependency, following the approach used by the make target: https://github.com/netdata/netdata/blob/ecf85b536835edb20ab6a1c00449ab1f51872f6e/CMakeLists.txt#L4282-L4290.
