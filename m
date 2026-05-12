From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add myself as maintainer for gruvbox tmuxplugin
Date: Tue, 12 May 2026 17:26:15 +0000
Message-ID: <519243.c4433067586@nixpkgs.nixlore.dev>
In-Reply-To: <519243@nixpkgs.nixlore.dev>
References: <519243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519243#issuecomment-4433067586
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't the commit `maintainers: add viena to lib.maintainers` ([4d66dbc](https://github.com/NixOS/nixpkgs/commit/4d66dbc701c4d36aec928a1757c20dfd04f2618c)) rather have message with the package's name as the prefix, e.g., `tmuxplugin-gruvbox: add viena as maintainer`?
> > At least I think that the commit message should state the package you are adding a maintainer to.
>
> I was following [this](https://github.com/NixOS/nixpkgs/blob/540e8fb1632be5afde393cc203bdb481313a32b8/CONTRIBUTING.md) so wasn't aware about it https://private-user-images.githubusercontent.com/169875752/591229267-f4ce1781-522a-4c54-bec9-712100b59727.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Nzg2MDY4NTUsIm5iZiI6MTc3ODYwNjU1NSwicGF0aCI6Ii8xNjk4NzU3NTIvNTkxMjI5MjY3LWY0Y2UxNzgxLTUyMmEtNGM1NC1iZWM5LTcxMjEwMGI1OTcyNy5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjYwNTEyJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI2MDUxMlQxNzIyMzVaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1kMWQ5MGIwOWJjODRiNDZiNjhjMDM3MmExNzE3NTk2YjkwZWI0ZTZkNmQ2YzE2NjI5YWQyZTJjMmFkMzZkMzgyJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZyZXNwb25zZS1jb250ZW50LXR5cGU9aW1hZ2UlMkZwbmcifQ.QbK74gzQgqcKQb3XwAIS0G8wkHMKwB3kfR6SFrDjats

@devnchill

Yeah, it's just that a change in a package should be prefixed with the package's name, at least according to this: [pkgs/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/540e8fb1632be5afde393cc203bdb481313a32b8/pkgs/README.md#commit-conventions)
