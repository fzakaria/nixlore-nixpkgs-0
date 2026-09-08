From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Tue, 08 Sep 2026 13:46:08 +0000
Message-ID: <547702.rc3958553073@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.2571105e5874@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.2571105e5874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3958553073
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/ffmpeg.patch b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
> @@ -24,51 +37,60 @@ index f7828a58..698751f9 100644
> [...]
> -@@ -300,7 +300,7 @@ async def get_silence(
> +@@ -511,7 +511,7 @@ async def get_silence(
>           return
>       # use ffmpeg for all other encodings
>       args = [
>  -        "ffmpeg",
> -+        "@ffmpeg@",
> ++        "@ffmpeg",

```suggestion
+        "@ffmpeg@",
```
