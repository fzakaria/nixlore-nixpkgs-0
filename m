From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: move OCTAVE_HISTFILE into env
Date: Tue, 24 Mar 2026 13:34:03 +0000
Message-ID: <502541.c4118360812@nixpkgs.nixlore.dev>
In-Reply-To: <502541@nixpkgs.nixlore.dev>
References: <502541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502541#issuecomment-4118360812
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters, I am not up-to-date with nixpkgs packaging guidelines. Is the `env` attrset now the one used to declare environment variables for package builds?

Just to be clear, `OCTAVE_HISTFILE` is only set here to make the build more reproducible by preventing a log file from being kept around. If this just passes the environment variable to the build, then it makes sense that this does not cause a rebuild.
