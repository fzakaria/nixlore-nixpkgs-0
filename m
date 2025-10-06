From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Mon, 06 Oct 2025 18:01:31 +0000
Message-ID: <447776.r3306356451@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#pullrequestreview-3306356451
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reviewed the [7.7.5->8.1.1](https://github.com/Jeffser/Alpaca/compare/7.7.5...8.1.1) diff and tested the newly added features, LGTM.

~~It currently fail to build on `master`, but this is due to `ctranslate2` being broken.~~

  nix log
CMake Error at third_party/cpu_features/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

EDIT: For clarity, I compared the diff against version `7.7.5`, as that was the version of `alpaca` in my (now closed) PR, which I had already tested and reviewed against `6.1.7`.

Reviewed-by: Gliczy <Gliczy@users.noreply.github.com>
