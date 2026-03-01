From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sun, 01 Mar 2026 01:00:37 +0000
Message-ID: <486412.c3978760923@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3978760923
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When rebasing against master it works for me but when I start it, I get this:
> https://private-user-images.githubusercontent.com/7258858/556472549-1888c523-6498-42c6-9edc-ed35eb6a13df.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzIzMjY5NDYsIm5iZiI6MTc3MjMyNjY0NiwicGF0aCI6Ii83MjU4ODU4LzU1NjQ3MjU0OS0xODg4YzUyMy02NDk4LTQyYzYtOWVkYy1lZDM1ZWI2YTEzZGYucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI2MDMwMSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNjAzMDFUMDA1NzI2WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9ODZjOTU4Y2FmMTliZWM0Y2Y4ODQ5NGE5M2IxZTc2ZDUwNTUzNzdmMTUyOGMyNjI4ZjZhNTQ3NTFhOTFlNmJlMCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.TWpoXe6L2Ge4yq184eJfKpSdDidW6FQIhAZsrcp_tNk
>
> Please wrap that in.

Doesn't embedding FFmpeg require for it to be built from source?

EDIT: to be clear FFmpeg gets downloaded as a binary if you press "Install now" and it works.

EDIT 2: some time ago i wasn't able to embed `ffmpeg` without rebuilding it from source (it requires a lot of time to compile), which was probably caused by a broken `ffmpeg` package.
