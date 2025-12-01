From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daisydisk: 4.3.1 -> 4.3.2
Date: Mon, 01 Dec 2025 17:14:10 +0000
Message-ID: <466741.c3597820625@nixpkgs.nixlore.dev>
In-Reply-To: <466741@nixpkgs.nixlore.dev>
References: <466741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466741#issuecomment-3597820625
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The auto-updater seems broken, something about hostPlatform.
>
> @blackxored on what system did you run it? I just ran this on M1 Pro Mac on Sequoia 15.7.1 and had no issues
>
> ```shell
> nix-shell maintainers/scripts/update.nix --argstr package daisydisk
> ```
>
> Anyways, works fine
>
> ```
> /nix/store/53cwmirql5czq59a63rizpfx2xxyj139-daisydisk-4.32
> ```
>
> https://private-user-images.githubusercontent.com/8790386/520647801-422b1763-5962-4507-b049-a8edee7e982a.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NjQ2MDk1MjUsIm5iZiI6MTc2NDYwOTIyNSwicGF0aCI6Ii84NzkwMzg2LzUyMDY0NzgwMS00MjJiMTc2My01OTYyLTQ1MDctYjA0OS1hOGVkZWU3ZTk4MmEucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI1MTIwMSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNTEyMDFUMTcxMzQ1WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9OTQ3MmM4MTlmMDZmYzliMjVhZTEyYmE1Zjk2MzhjYTA2NGRmNWZhYTEyOGI5Mjk0Y2M0ODMwMTFjMzNlNmQzYSZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.YkzK9zFc1WPmmN-VvOcJuBXB5W_ErT1q6zQJzafnCg8

I meant on CI, sorry.
