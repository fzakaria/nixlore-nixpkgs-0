From: "dvorak0" <dvorak0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Mon, 15 Sep 2025 05:29:03 +0000
Message-ID: <431371.c3290543078@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3290543078
X-GitHub-Login: dvorak0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nyxvectar Thanks for your PR at first. I hope to know if the package is already working and ready to merge? From my side, I'm not with the unstable branch but nixos-24.04 (https://github.com/dvorak0/nixpkgs/tree/nixos-24.05-dingtalk), I cherry-pick the commit and found it's failed to build it. 

Any advance on this issue would be super helpful to me. Thanks.

```
setting RPATH to: /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk:/nix/store/xc9l92rl3ndvhwi8a6yj01icn1d8vfp9-libGL-1.7.0/lib:/nix/store/m4r9jmsvgv8k0vsb72vkq91667yjdf9h-libxkbcommon-1.7.0/lib:/build/root/opt/apps/com.alibabainc.dingtalk/files/7.6.45-Release.5062501:/nix/store/dd13q38yxm9qppjclsvwn10dscsf0l9w-gcc-13.2.0-libgcc/lib
auto-patchelf: 16 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libaprutil-1.so.0
error: auto-patchelf could not satisfy dependency libgcrypt.so.20 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libssh2.so.1
error: auto-patchelf could not satisfy dependency librtmp.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libcurl.so.4
error: auto-patchelf could not satisfy dependency libcom_err.so.2 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libcurl.so.4
error: auto-patchelf could not satisfy dependency libldap_r-2.4.so.2 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libcurl.so.4
error: auto-patchelf could not satisfy dependency liblber-2.4.so.2 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libcurl.so.4
error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgdkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libXmu.so.6 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgdkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgdkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libXmu.so.6 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libapr-1.so.0
error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
error: auto-patchelf could not satisfy dependency libXmu.so.6 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/r4ijcx1zzyaxnhycy61g58x07vk2bk7c-dingtalk-7.6.45.5062501.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgdkglext-x11-1.0.so.0
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
       > error: auto-patchelf could not satisfy dependency libXmu.so.6 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
       > error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
       > error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libapr-1.so.0
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
       > error: auto-patchelf could not satisfy dependency libXmu.so.6 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
       > error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/h3mnnxg6z1ixba6zcdivfa79b08a4lkj-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix-store -l /nix/store/r4ijcx1zzyaxnhycy61g58x07vk2bk7c-dingtalk-7.6.45.5062501.drv'.
```
