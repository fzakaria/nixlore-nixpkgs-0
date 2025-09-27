From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-patrol: init at 1.7-unstable-2022-05-02
Date: Sat, 27 Sep 2025 20:24:25 +0000
Message-ID: <446642.c3342024340@nixpkgs.nixlore.dev>
In-Reply-To: <446642@nixpkgs.nixlore.dev>
References: <446642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446642#issuecomment-3342024340
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446642`
Commit: [`04aadcb0c9b21aa30334a1bfc9eb397255e7776b`](https://github.com/NixOS/nixpkgs/commit/04aadcb0c9b21aa30334a1bfc9eb397255e7776b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04aadcb0c9b21aa30334a1bfc9eb397255e7776b..pull/446642/head))
Merge: [`cb49b895d32f86336c868bbd7e07974d0666ac66`](https://github.com/NixOS/nixpkgs/commit/cb49b895d32f86336c868bbd7e07974d0666ac66)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/18064362544

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ascii-patrol

---

Error logs: `x86_64-darwin`

ascii-patrol
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash
Building dependencies...
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 2: g++: command not found
make: *** No rule to make target &#x27;depend&#x27;, needed by &#x27;all&#x27;.  Stop.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ascii-patrol

---

Error logs: `aarch64-darwin`

ascii-patrol
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash
Building dependencies...
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: g++: command not found
make: *** No rule to make target &#x27;depend&#x27;, needed by &#x27;all&#x27;.  Stop.</pre>
