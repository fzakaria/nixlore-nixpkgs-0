From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 12:25:02 +0000
Message-ID: <434823.r3132072834@nixpkgs.nixlore.dev>
In-Reply-To: <434823@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#pullrequestreview-3132072834
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds and looks good otherwise. Looking a bit closer at it, we need to figure out the right name. What are we packaging here, really?

Looking at the [long-unmaintained original repo](https://github.com/tomojitakasu/RTKLIB), with the one from `rtklibexplorer` being a well maintained fork, I see this:
- The "thing" is `RTKLIB`.
- `rtklibexplorer` is the name of the organization to fork it.
- `rtkexplorer.com` is their website (inconsistent already!)

Thus, I think we should call the package `rtklib`. Both in the directory and pname.

WDYT?

---

Note that this is also what others used to call this, i.e. the version numbers from https://www.rtklib.com/, I can find on repology as well: https://repology.org/project/rtklib/versions

But it makes no sense to package that, given it's more than 8 years old.
