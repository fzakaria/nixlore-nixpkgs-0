From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: remove unnecessary --set-rpath from patchelf to fix lms segfault
Date: Sun, 19 Apr 2026 23:39:47 +0000
Message-ID: <511533.c4277086646@nixpkgs.nixlore.dev>
In-Reply-To: <511533@nixpkgs.nixlore.dev>
References: <511533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511533#issuecomment-4277086646
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the fix!
>
> I do note that while this removes the segfault, I was unable to get `lms serve` to run. How is it on your end?
> https://private-user-images.githubusercontent.com/1707779/580498596-f61fd2b7-d313-4e3f-aae1-6069301abd36.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzY2NDE4ODUsIm5iZiI6MTc3NjY0MTU4NSwicGF0aCI6Ii8xNzA3Nzc5LzU4MDQ5ODU5Ni1mNjFmZDJiNy1kMzEzLTRlM2YtYWFlMS02MDY5MzAxYWJkMzYucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI2MDQxOSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNjA0MTlUMjMzMzA1WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9YjhmNzlkM2RhZWM0MzE5NjRlZTliOGY5MWI4NWQ1NmFiMzdjYzVhYTAyYWZhZWNhNTczYjc4ZjY0NDhhZGM5ZCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmcmVzcG9uc2UtY29udGVudC10eXBlPWltYWdlJTJGcG5nIn0.DFr_-rKkDtBuKLS8uxW0wLbmwPbbQ8wrsCv62OFo--A

Server appears to be working on my side, my package repo is pointed at my forks master which has this merged in already, so it may be something with it running from shell vs a system package but I don't know for sure if that is why it isn't working for you.

https://github.com/user-attachments/assets/bde1d635-38ac-485b-acb2-cd40230fc9ac
