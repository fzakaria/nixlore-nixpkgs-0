From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Tue, 07 Oct 2025 03:32:54 +0000
Message-ID: <445447.c3375064195@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3375064195
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6. Write your own patch (or substituteInPlace) within nixpkgs
> 7. (Only if there is multiple package variants): If cmake 4 compat exists with some variants and not others, overriding by cmake flag may make sense, e.g. `"-DCMAKE_POLICY_VERSION_MINIMUM=3.5"`

want to double-check the ordering here. in other contexts i would expect to prefer a config-based build fix (`cmakeFlags`) over a non-upstreamable (due to upstream being unresponsive) patch/`postPatch`.

are we just starting from different preferences here, or is there a reason to flip those preferences specifically for these cmake changes?
