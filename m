From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xarray-einstats: 0.9.1 -> 0.10.0
Date: Fri, 08 May 2026 23:07:01 +0000
Message-ID: <518085.c4410494919@nixpkgs.nixlore.dev>
In-Reply-To: <518085@nixpkgs.nixlore.dev>
References: <518085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518085#issuecomment-4410494919
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518085`
Commit: `5f57d1664d56055678376173aee546d08d58f128`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist

  :white_check_mark: 12 packages built:

- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python314Packages.xarray-einstats
- python314Packages.xarray-einstats.dist

---

Error logs: `x86_64-linux`

python313Packages.arviz-plots
<pre>FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
============ 72 failed, 540 passed, 4 skipped in 288.31s (0:04:48) =============</pre>

python314Packages.arviz-plots
<pre>FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
============ 72 failed, 540 passed, 4 skipped in 247.94s (0:04:07) =============</pre>
