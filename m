From: "roeybenarieh" <roeybenarieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_prometheus_3.7.2_=E2=86=92_3.8.0?=
Date: Thu, 04 Dec 2025 14:59:49 +0000
Message-ID: <467842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467842
X-GitHub-Login: roeybenarieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

prometheus

### Upstream version

3.8.0

### Nixpkgs version

3.7.2

### Changelog

3.8.0 / 2025-11-28      [CHANGE] Remote-write 2 (receiving): Update to 2.0-rc.4 spec. "created timestamp" (CT) is now called "start timestamp" (ST). #17411     [CHANGE] TSDB: Native Histogram Custom Bounds with a NaN threshold are now rejected. #17287     [FEATURE] OAuth2: support jwt-bearer grant-type (RFC7523 3.1). #17592     [FEATURE] Dockerfile: Add OpenContainers spec labels to Dockerfile. #16483     [FEATURE] SD: Add unified AWS service discovery for ec2, lightsail and ecs services. #17046     [FEATURE] Native histograms are now a stable, but optional feature, use the scrape_native_histogram config setting. #17232 #17315     [FEATURE] UI: Support anchored and smoothed keyword in promql editor. #17239     [FEATURE] UI: Show detailed relabeling steps for each discovered target. #17337     [FEATURE] Alerting: Add urlQueryEscape to template functions. #17403     [FEATURE] Promtool: Add Remote-Write 2.0 support to promtool push metrics via the --protobuf_message flag. #17417     [ENHANCEMENT] Clarify the docs about handling negative native histograms. #17249     [ENHANCEMENT] Mixin: Add static UID to the remote-write dashboard. #17256     [ENHANCEMENT] PromQL: Reconcile mismatched NHCB bounds in Add and Sub. #17278     [ENHANCEMENT] Alerting: Add "unknown" state for alerting rules that haven't been evaluated yet. #17282     [ENHANCEMENT] Scrape: Allow simultaneous use of classic histogram → NHCB conversion and zero-timestamp ingestion. #17305     [ENHANCEMENT] UI: Add smoothed/anchored in explain. #17334     [ENHANCEMENT] OTLP: De-duplicate any target_info samples with the same timestamp for the same series. #17400     [ENHANCEMENT] Document use_fips_sts_endpoint in sigv4 config sections. #17304     [ENHANCEMENT] Document Prometheus Agent. #14519     [PERF] PromQL: Speed up parsing of variadic functions. #17316     [PERF] UI: Speed up alerts/rules/... pages by not rendering collapsed content. #17485     [PERF] UI: Performance improvement when getting label name and values in promql editor. #17194     [PERF] UI: Speed up /alerts for many firing alerts via virtual scrolling. #17254     [BUGFIX] PromQL: Fix slice indexing bug in info function on churning series. #17199     [BUGFIX] API: Reduce lock contention on /api/v1/targets. #17306     [BUGFIX] PromQL: Consistent handling of gauge vs. counter histograms in aggregations. #17312     [BUGFIX] TSDB: Allow NHCB with -Inf as the first custom value. #17320     [BUGFIX] UI: Fix duplicate loading of data from the API speed up rendering of some pages. #17357     [BUGFIX] Old UI: Fix createExpressionLink to correctly build /graph URLs so links from Alerts/Rules work again. #17365     [BUGFIX] PromQL: Avoid panic when parsing malformed info call. #17379     [BUGFIX] PromQL: Include histograms when enforcing sample_limit. #17390     [BUGFIX] Config: Fix panic if TLS CA file is absent. #17418     [BUGFIX] PromQL: Fix histogram_fraction for classic histograms and NHCB if lower bound is in the first bucket. #17424  3.7.3 / 2025-10-29      [BUGFIX] UI: Revert changed (and breaking) redirect behavior for -web.external-url if -web.route-prefix is configured, which was introduced in #17240. #17389     [BUGFIX] Fix federation of some native histograms. #17299 #17409     [BUGFIX] promtool: check config would fail when --lint=none flag was set. #17399 #17414     [BUGFIX] Remote-write: fix a deadlock in the queue resharding logic that can lead to suboptimal queue behavior. #17412

### Additional context

_No response_

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467842
