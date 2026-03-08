From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decent-sampler: tarball doesn't exist
Date: Sun, 08 Mar 2026 22:15:45 +0000
Message-ID: <497975.c4020133166@nixpkgs.nixlore.dev>
In-Reply-To: <497975@nixpkgs.nixlore.dev>
References: <497975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497975#issuecomment-4020133166
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author of the package has changed where he hosts the files, thus breaking current nix builds. The download page is here:
https://store.decentsamples.com/downloads/decent-sampler/versions

and the urls to download are now of the form:

```
https://98379b15d2b7e421989ad0783ccb292b.r2.cloudflarestorage.com/decent-samples/production/builds/ds/1.16.0/Decent_Sampler-1.16.0-Linux-Static-x86_64.tar.gz?X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=953b755d189ec5fa4679b898372d6b6d%2F20260308%2Fauto%2Fs3%2Faws4_request&X-Amz-Date=20260308T204446Z&X-Amz-SignedHeaders=host&X-Amz-Expires=3600&X-Amz-Signature=6ad892bddb1426aeb0a5e45ed7db6c170b3563a2d0d27e22ac777c38c3286d4b
```

These seem to be time-sensitive signed url's. I'm not sure I can put them in a build file.
