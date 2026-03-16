From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 05:30:39 +0000
Message-ID: <500215.rc2938246562@nixpkgs.nixlore.dev>
In-Reply-To: <500215.r3951402496@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.r3951402496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938246562
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/0001-all-patches.patch b/pkgs/by-name/de/depthai-core/0001-all-patches.patch
> @@ -0,0 +1,525 @@
> [...]
> +@@ -257,7 +257,7 @@ bool DeviceGate::HTTPImpl::createSession(
> +             }
> + 
> +             // TODO(themarpe) - Inefficient
> +-            httplib::MultipartFormDataItems items = {
> ++            httplib::UploadFormDataItems items = {
> +                 {"file", std::string(package.begin(), package.end()), "depthai-device-kb-fwp.tar.xz", "application/octet-stream"},
> +             };

should be upstreamed in a PR then pull the patch from the PR, so it can be dropped when merged.
