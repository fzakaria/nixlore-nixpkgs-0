From: "TimaFrolov" <TimaFrolov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustfs (Timed out on aarch64-linux)
Date: Thu, 19 Nov 2026 22:26:00 +0000
Message-ID: <590636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590636
X-GitHub-Login: TimaFrolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

rustfs 1.0.6 is currently unavailable in binary cache for aarch64-linux - the build job failed with "Timed out" after ~5.3h 
Looking at the [history](https://hydra.nixos.org/job/nixpkgs/unstable/rustfs.aarch64-linux/all) it seems to be a pattern for this job.
I would assume `meta.timeout` should be set here, but I am not sure to what value. (When the job is succeeding it seems to be within 5_ish_ hours, so... 6h? 9h to be sure? 12h to be extra sure?)

I don't see clear instructions in this template on where to write in which order, so I'm going to post it here, and then post link to the issue in infra matrix chat (according to template, that is the place to write when the job was manually cancelled)

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/353915049

### Relevant log output

```console
-
```

### Additional context

_No response_

### System metadata

-

### Notify maintainers

@MarcelCoding @adamcstephens 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590636
