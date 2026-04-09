From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Thu, 09 Apr 2026 02:58:34 +0000
Message-ID: <501286.c4211140042@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4211140042
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _After locking the screen I saw `gdm-greeter` as the username and was unable to unlock_
>
> https://private-user-images.githubusercontent.com/20080233/569875898-5ee31fc1-aded-469e-b12b-02c39a7e6105.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzU3MDMxOTUsIm5iZiI6MTc3NTcwMjg5NSwicGF0aCI6Ii8yMDA4MDIzMy81Njk4NzU4OTgtNWVlMzFmYzEtYWRlZC00NjllLWIxMmItMDJjMzlhN2U2MTA1LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA0MDklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwNDA5VDAyNDgxNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTdlMjAzZmJkOTE2MTMyYWM2YmFhZTRiZjcxMjA4ODBjOTgxNmExM2Q4Mzg2OWI3ZGIwN2QxOTAyNjhhMDQ1ZWYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.oxpcGraR5V0janRZrsWgy6wXCnwdKVhEfsHJpgPtw4U

It's worth mentioning that I encounter this issue running gnome 49.4 on nixos-unstable as well. I run a somewhat nonstandard configuration, though, with systemd-homed managing user accounts and encrypted home directories.

Regardless, I am interested in addressing this issue with gdm and userdb. Would it be better to attempt it in a separate PR for gnome 49 or branch off this PR?
