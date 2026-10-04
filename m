From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.{rocshmem,hipsparselt}: init at 7.2.3
Date: Sun, 04 Oct 2026 04:24:19 +0000
Message-ID: <538426.c5976546688@nixpkgs.nixlore.dev>
In-Reply-To: <538426@nixpkgs.nixlore.dev>
References: <538426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538426#issuecomment-5976546688
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears torch is looking for these two dependencies during it's build. Any idea if they should be included or known issues if they were included?

For example:
```
python3.13-torch> CMake Warning at cmake/public/LoadHIP.cmake:79 (find_package):
python3.13-torch>   By not providing "Findhipsparselt.cmake" in CMAKE_MODULE_PATH this project
python3.13-torch>   has asked CMake to find a package configuration file provided by
python3.13-torch>   "hipsparselt", but CMake did not find one.
python3.13-torch>
python3.13-torch>   Could not find a package configuration file provided by "hipsparselt" with
python3.13-torch>   any of the following names:
python3.13-torch>
python3.13-torch>     hipsparselt.cps
python3.13-torch>     hipsparseltConfig.cmake
python3.13-torch>     hipsparselt-config.cmake
```
