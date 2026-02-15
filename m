From: "majkrzak" <majkrzak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_influxdb3_3.0.1_=E2=86=92_3.4.0?=
Date: Sun, 15 Feb 2026 12:46:10 +0000
Message-ID: <488097.c3904394545@nixpkgs.nixlore.dev>
In-Reply-To: <488097@nixpkgs.nixlore.dev>
References: <488097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488097#issuecomment-3904394545
X-GitHub-Login: majkrzak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the @dstremur PR with hashes for the latest 3.8.1 version.
```nix
{ 
   src.rev = "c2bb0eb1c0f6c9893c7630b7b8936dc799ffb5cd";
   src.hash = "sha256-lOcofjBWYZ0Ggow0sw4faxiWDEIVuT0NsRTPFT3I9z4=";
   cargoHash = "sha256-QHfKZd6xHHNQBmltPIBK97spWa3xCiL7SE5FNnxZNXY=";
}
```
 
Sadly it is failing with following. The curent 3.0.1 builds well :/
```
       >   File "/nix/store/52b535nkd0vn9vvm5vvibb4q7hz9rz0n-python3-3.13.11-env/lib/python3.13/subprocess.py", line 577, in run
       >     raise CalledProcessError(retcode, process.args,
       >                              output=stdout, stderr=stderr)
       > subprocess.CalledProcessError: Command '['cargo', 'metadata', '--format-version', '1', '--no-deps', '--manifest-path', '/nix/store/3ys0clayvw2x42blm7czwl3xkc31knva-influxdb3-3.8.1-vendor-staging/git/c7612d1a8cadb59c0183896524f51ebe44515623/catalog_cache/Cargo.toml']' returned non-zero exit status 101.
```

@oddlama influxdb3 is now way behind, maybe introducing automatic updates could help and offload some work?
