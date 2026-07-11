From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdalMinimal
Date: Sat, 11 Jul 2026 03:51:58 +0000
Message-ID: <540609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540609
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build normally

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336726884

### Relevant log output
```console
gdrivers/vrtderived.py ..................................sssssssssssssss [ 66%]
ssssssssssssssssssssssssssss............................................ [ 67%]
........................................................................ [ 67%]
........................................................................ [ 67%]
........................................................................ [ 68%]
........................................................................ [ 68%]
........................................................................ [ 68%]
........................................................................ [ 69%]
........................................................................ [ 69%]
........................................................................ [ 69%]
........................................................................ [ 70%]
........................................................................ [ 70%]
........................................................................ [ 70%]
........................................................................ [ 71%]
........................................................................ [ 71%]
........................................................................ [ 71%]
.......................................                                  [ 71%]
gdrivers/vrtfilt.py .........                                            [ 71%]
gdrivers/vrtlut.py ..                                                    [ 71%]
gdrivers/vrtmask.py ...........                                          [ 71%]
gdrivers/vrtmultidim.py .............ssss.ssssssssssssssssssssssssss.... [ 72%]
....sss....s                                                             [ 72%]
gdrivers/vrtovr.py .........                                             [ 72%]
gdrivers/vrtpansharpen.py ..................                             [ 72%]
gdrivers/vrtprocesseddataset.py ..................sssssssssssssssssss... [ 72%]
......................                                                   [ 72%]
gdrivers/vrtrawlink.py .....................                             [ 72%]
gdrivers/vrtwarp.py ...........s...................                      [ 72%]
gdrivers/wcs.py ss........................                               [ 72%]
gdrivers/webp.py ..........                                              [ 73%]
gdrivers/wmts.py .......................................                 [ 73%]
gdrivers/xmp.py .........ssssss..ssss..                                  [ 73%]
gdrivers/xyz.py ......................                                   [ 73%]
gdrivers/zarr_driver.py ................................................ [ 73%]
........................................................................ [ 73%]
........................................................................ [ 74%]
........................................................................ [ 74%]
........................................................................ [ 74%]
........................................................................ [ 75%]
........................................................................ [ 75%]
........................................................s............... [ 75%]
...ssss................................................................. [ 76%]
......................................sF................................ [ 76%]
.....................................................s.................. [ 76%]
...                                                                      [ 76%]
gdrivers/zarr_kerchunk_json.py ......................................... [ 77%]
...............................................s.....................sss [ 77%]
ssssssss..                                                               [ 77%]
gdrivers/zarr_kerchunk_parquet.py ..........s....................ssss    [ 77%]
gdrivers/zmap.py ...                                                     [ 77%]
osr/osr_basic.py ....................................................... [ 77%]
..............................                                           [ 77%]
osr/osr_cf1.py ....                                                      [ 77%]
osr/osr_compd.py .........                                               [ 78%]
osr/osr_ct.py ..................................                         [ 78%]
osr/osr_ct_proj.py ............s..s...................                   [ 78%]
osr/osr_epsg.py ................................                         [ 78%]
osr/osr_erm.py ...                                                       [ 78%]
osr/osr_esri.py ...............................                          [ 78%]
osr/osr_micoordsys.py ...                                                [ 78%]
osr/osr_ozi.py ...                                                       [ 78%]
osr/osr_pci.py .......                                                   [ 78%]
osr/osr_pm.py ...                                                        [ 78%]
osr/osr_proj4.py ............................                            [ 78%]
osr/osr_url.py sss.....                                                  [ 78%]
osr/osr_usgs.py ...                                                      [ 78%]
osr/osr_validate.py ......                                               [ 78%]
osr/osr_xml.py ...                                                       [ 78%]
alg/applyverticalshiftgrid.py .......                                    [ 78%]
alg/checksum.py ..                                                       [ 78%]
alg/contour.py .........................                                 [ 79%]
alg/cutline.py ....                                                      [ 79%]
alg/dither.py .                                                          [ 79%]
alg/fillnodata.py ........................                               [ 79%]
alg/gcps2homography.py .........                                         [ 79%]
alg/homography.py ..                                                     [ 79%]
alg/los.py .                                                             [ 79%]
alg/polygonize.py ..........                                             [ 79%]
alg/proximity.py ...                                                     [ 79%]
alg/rasterize.py ..........................................              [ 79%]
alg/reproject.py ....                                                    [ 79%]
alg/sieve.py .........                                                   [ 79%]
alg/transformgeoloc.py .                                                 [ 79%]
alg/warp.py ............................................................ [ 79%]
........................................................................ [ 80%]
........................................................................ [ 80%]
........................................................................ [ 80%]
........................................................................ [ 81%]
........................................................................ [ 81%]
....................                                                     [ 81%]
gnm/gnm_test.py ........                                                 [ 81%]
utilities/test_gdal.py ............................                      [ 81%]
utilities/test_gdal_contour.py .................                         [ 81%]
utilities/test_gdal_contour_lib.py ...............                       [ 81%]
utilities/test_gdal_create.py ....s.....                                 [ 81%]
utilities/test_gdal_footprint.py .....                                   [ 81%]
utilities/test_gdal_footprint_lib.py ..................................  [ 82%]
utilities/test_gdal_grid.py ............................................ [ 82%]
....                                                                     [ 82%]
utilities/test_gdal_grid_lib.py ........................................ [ 82%]
..................                                                       [ 82%]
utilities/test_gdal_rasterize.py ..........                              [ 82%]
utilities/test_gdal_rasterize_lib.py ................                    [ 82%]
utilities/test_gdal_translate.py ....................................... [ 82%]
......                                                                   [ 82%]
utilities/test_gdal_translate_lib.py ................................... [ 82%]
.................................................                        [ 83%]
utilities/test_gdaladdo.py .............                                 [ 83%]
utilities/test_gdalalg_convert.py ....                                   [ 83%]
utilities/test_gdalalg_dataset.py .                                      [ 83%]
utilities/test_gdalalg_dataset_check.py .........                        [ 83%]
utilities/test_gdalalg_dataset_copy.py .......                           [ 83%]
utilities/test_gdalalg_dataset_delete.py ....                            [ 83%]
utilities/test_gdalalg_dataset_identify.py .................             [ 83%]
utilities/test_gdalalg_dataset_rename.py ....                            [ 83%]
utilities/test_gdalalg_driver_gti_create.py .....                        [ 83%]
utilities/test_gdalalg_external.py ...................                   [ 83%]
utilities/test_gdalalg_info.py ...............s...                       [ 83%]
utilities/test_gdalalg_mdim.py ..                                        [ 83%]
utilities/test_gdalalg_mdim_convert.py .......sss.                       [ 83%]
utilities/test_gdalalg_mdim_info.py ssssssss                             [ 83%]
utilities/test_gdalalg_mdim_mosaic.py ssssssssssssssssssssssssssss       [ 83%]
utilities/test_gdalalg_pipeline.py ...............s..................... [ 84%]
......                                                                   [ 84%]
utilities/test_gdalalg_raster.py ..                                      [ 84%]
utilities/test_gdalalg_raster_as_features.py .................           [ 84%]
utilities/test_gdalalg_raster_aspect.py .............                    [ 84%]
utilities/test_gdalalg_raster_blend.py ................................. [ 84%]
........................................................................ [ 84%]
..............................................                           [ 84%]
utilities/test_gdalalg_raster_calc.py ssssssssssssssssssssssssssssssssss [ 85%]
sssssssssssssssssssssssssssssssssssssssssssssssssssssssss                [ 85%]
utilities/test_gdalalg_raster_clean_collar.py ............               [ 85%]
utilities/test_gdalalg_raster_clip.py ....s.................             [ 85%]
utilities/test_gdalalg_raster_color_map.py ....................          [ 85%]
utilities/test_gdalalg_raster_compare.py ............................... [ 85%]
........................................................................ [ 85%]
.....................................................                    [ 86%]
utilities/test_gdalalg_raster_contour.py .................               [ 86%]
utilities/test_gdalalg_raster_convert.py .......                         [ 86%]
utilities/test_gdalalg_raster_create.py ................................ [ 86%]
.........                                                                [ 86%]
utilities/test_gdalalg_raster_edit.py .................................  [ 86%]
utilities/test_gdalalg_raster_fill_nodata.py ..........                  [ 86%]
utilities/test_gdalalg_raster_footprint.py ....................          [ 86%]
utilities/test_gdalalg_raster_hillshade.py .....................         [ 86%]
utilities/test_gdalalg_raster_index.py ............ssssssssss            [ 86%]
utilities/test_gdalalg_raster_info.py ................                   [ 87%]
utilities/test_gdalalg_raster_materialize.py .........                   [ 87%]
utilities/test_gdalalg_raster_mosaic.py ...............................  [ 87%]
utilities/test_gdalalg_raster_neighbors.py ............................. [ 87%]
.........                                                                [ 87%]
utilities/test_gdalalg_raster_nodata_to_alpha.py ....                    [ 87%]
utilities/test_gdalalg_raster_overview.py ........................       [ 87%]
utilities/test_gdalalg_raster_overview_refresh.py ..................     [ 87%]
utilities/test_gdalalg_raster_pansharpen.py ..........                   [ 87%]
utilities/test_gdalalg_raster_pipeline.py .............................. [ 87%]
........s..                                                              [ 87%]
utilities/test_gdalalg_raster_pixel_info.py ............................ [ 87%]
..............                                                           [ 88%]
utilities/test_gdalalg_raster_polygonize.py ....................         [ 88%]
utilities/test_gdalalg_raster_proximity.py ...............               [ 88%]
utilities/test_gdalalg_raster_reclassify.py ...............              [ 88%]
utilities/test_gdalalg_raster_reproject.py ....................          [ 88%]
utilities/test_gdalalg_raster_resize.py .....                            [ 88%]
utilities/test_gdalalg_raster_rgb_to_palette.py ....................s..  [ 88%]
utilities/test_gdalalg_raster_roughness.py .........                     [ 88%]
utilities/test_gdalalg_raster_scale.py .....................             [ 88%]
utilities/test_gdalalg_raster_select.py ........                         [ 88%]
utilities/test_gdalalg_raster_set_type.py ..                             [ 88%]
utilities/test_gdalalg_raster_sieve.py .........                         [ 88%]
utilities/test_gdalalg_raster_slope.py ..............                    [ 88%]
utilities/test_gdalalg_raster_stack.py ....                              [ 88%]
utilities/test_gdalalg_raster_tile.py .................................. [ 88%]
.................................s...................................... [ 89%]
.....................                                                    [ 89%]
utilities/test_gdalalg_raster_tpi.py ........                            [ 89%]
utilities/test_gdalalg_raster_tri.py ..........                          [ 89%]
utilities/test_gdalalg_raster_unscale.py ........                        [ 89%]
utilities/test_gdalalg_raster_update.py ............                     [ 89%]
utilities/test_gdalalg_raster_viewshed.py ..............                 [ 89%]
utilities/test_gdalalg_raster_zonal_stats.py .........sss......sss.s.s.. [ 89%]
.ssssssssssssssssssssssssssssssssssssssssssssssss....................... [ 89%]
............................................................s......      [ 90%]
utilities/test_gdalalg_vector.py ..                                      [ 90%]
utilities/test_gdalalg_vector_buffer.py .......                          [ 90%]
utilities/test_gdalalg_vector_check_coverage.py ...........              [ 90%]
utilities/test_gdalalg_vector_check_geometry.py ........................ [ 90%]
....                                                                     [ 90%]
utilities/test_gdalalg_vector_clean_coverage.py ..................       [ 90%]
utilities/test_gdalalg_vector_clip.py .................................. [ 90%]
.                                                                        [ 90%]
utilities/test_gdalalg_vector_combine.py ......................          [ 90%]
utilities/test_gdalalg_vector_concat.py ......................           [ 90%]
utilities/test_gdalalg_vector_concave_hull.py ..............             [ 91%]
utilities/test_gdalalg_vector_convert.py ............................... [ 91%]
...                                                                      [ 91%]
utilities/test_gdalalg_vector_convex_hull.py ...                         [ 91%]
utilities/test_gdalalg_vector_create.py ...........................      [ 91%]
utilities/test_gdalalg_vector_dissolve.py ....                           [ 91%]
utilities/test_gdalalg_vector_edit.py ...........                        [ 91%]
utilities/test_gdalalg_vector_explode_collections.py .........           [ 91%]
utilities/test_gdalalg_vector_export_schema.py s.                        [ 91%]
utilities/test_gdalalg_vector_filter.py ........                         [ 91%]
utilities/test_gdalalg_vector_grid.py .................................. [ 91%]
.......................................................                  [ 91%]
utilities/test_gdalalg_vector_index.py .........................         [ 91%]
utilities/test_gdalalg_vector_info.py ....................               [ 92%]
utilities/test_gdalalg_vector_layer_algebra.py ...................       [ 92%]
utilities/test_gdalalg_vector_make_point.py ..............               [ 92%]
utilities/test_gdalalg_vector_make_valid.py ..........                   [ 92%]
utilities/test_gdalalg_vector_materialize.py ...........s..              [ 92%]
utilities/test_gdalalg_vector_partition.py ........sss..........s......  [ 92%]
utilities/test_gdalalg_vector_pipeline.py .............................. [ 92%]
.......................                                                  [ 92%]
utilities/test_gdalalg_vector_rasterize.py ............................. [ 92%]
.................                                                        [ 92%]
utilities/test_gdalalg_vector_rename_layer.py ................           [ 92%]
utilities/test_gdalalg_vector_reproject.py .......                       [ 92%]
utilities/test_gdalalg_vector_segmentize.py ..                           [ 92%]
utilities/test_gdalalg_vector_select.py ...........                      [ 93%]
utilities/test_gdalalg_vector_set_field_type.py ........................ [ 93%]
............                                                             [ 93%]
utilities/test_gdalalg_vector_set_geom_type.py ......................... [ 93%]
..                                                                       [ 93%]
utilities/test_gdalalg_vector_simplify.py ...                            [ 93%]
utilities/test_gdalalg_vector_simplify_coverage.py ...........           [ 93%]
utilities/test_gdalalg_vector_sort.py .....................              [ 93%]
utilities/test_gdalalg_vector_sql.py ...............                     [ 93%]
utilities/test_gdalalg_vector_swap_xy.py .                               [ 93%]
utilities/test_gdalalg_vector_update.py .................                [ 93%]
utilities/test_gdalalg_vsi.py .                                          [ 93%]
utilities/test_gdalalg_vsi_copy.py ..............                        [ 93%]
utilities/test_gdalalg_vsi_delete.py ......                              [ 93%]
utilities/test_gdalalg_vsi_list.py ..                                    [ 93%]
utilities/test_gdalalg_vsi_move.py ....                                  [ 93%]
utilities/test_gdalalg_vsi_sozip.py ............                         [ 93%]
utilities/test_gdalalg_vsi_sync.py ....                                  [ 93%]
utilities/test_gdalbuildvrt.py ................                          [ 93%]
utilities/test_gdalbuildvrt_lib.py ..................................... [ 94%]
.....................................                                    [ 94%]
utilities/test_gdaldem.py ...................                            [ 94%]
utilities/test_gdaldem_lib.py .......................................... [ 94%]
.............................                                            [ 94%]
utilities/test_gdalenhance.py ......                                     [ 94%]
utilities/test_gdalinfo.py ............................................. [ 94%]
..                                                                       [ 94%]
utilities/test_gdalinfo_lib.py ...s..s................s....              [ 94%]
utilities/test_gdallocationinfo.py .........................             [ 95%]
utilities/test_gdalmanage.py ..............                              [ 95%]
utilities/test_gdalmdiminfo.py ..                                        [ 95%]
utilities/test_gdalmdiminfo_lib.py .ssss...s                             [ 95%]
utilities/test_gdalmdimtranslate.py ...                                  [ 95%]
utilities/test_gdalmdimtranslate_lib.py ..............ss..s              [ 95%]
utilities/test_gdalsrsinfo.py ..................                         [ 95%]
utilities/test_gdaltindex.py .....                                       [ 95%]
utilities/test_gdaltindex_lib.py ...........                             [ 95%]
utilities/test_gdaltransform.py ................                         [ 95%]
utilities/test_gdalwarp.py ...........................x................. [ 95%]
.....                                                                    [ 95%]
utilities/test_gdalwarp_lib.py ......................................s.. [ 95%]
........................................................................ [ 96%]
sss..................................................................... [ 96%]
..................................................                       [ 96%]
utilities/test_gnmutils.py .......                                       [ 96%]
utilities/test_nearblack.py ......                                       [ 96%]
utilities/test_nearblack_lib.py ........................................ [ 97%]
..                                                                       [ 97%]
utilities/test_ogr2ogr.py .....ssssss................................... [ 97%]
..........................................s                              [ 97%]
utilities/test_ogr2ogr_lib.py .......................................... [ 97%]
........................................................................ [ 97%]
.......ss...............................                                 [ 98%]
utilities/test_ogrinfo.py .......................................        [ 98%]
utilities/test_ogrinfo_lib.py .....s..s....ss.....                       [ 98%]
utilities/test_ogrlineref.py ....                                        [ 98%]
utilities/test_ogrtindex.py ........                                     [ 98%]
utilities/test_sozip.py ......                                           [ 98%]
pyscripts/gdal2tiles/test_add_alpha_band_to_string_vrt.py .....          [ 98%]
pyscripts/gdal2tiles/test_add_gdal_warp_options_to_string.py ...         [ 98%]
pyscripts/gdal2tiles/test_logger.py .                                    [ 98%]
pyscripts/gdal2tiles/test_nb_data_bands.py .....                         [ 98%]
pyscripts/gdal2tiles/test_option_parser.py ....................          [ 98%]
pyscripts/gdal2tiles/test_reproject_dataset.py ....                      [ 98%]
pyscripts/gdal2tiles/test_setup_input_srs.py ...                         [ 98%]
pyscripts/gdal2tiles/test_setup_no_data_value.py ...                     [ 98%]
pyscripts/gdal2tiles/test_update_alpha_value_for_non_alpha_inputs.py .   [ 98%]
pyscripts/gdal2tiles/test_vsimem.py .                                    [ 98%]
pyscripts/test_gdal2tiles.py ............s......................s...s.s. [ 98%]
                                                                         [ 98%]
pyscripts/test_gdal2xyz.py .......                                       [ 98%]
pyscripts/test_gdal_calc.py ....................................         [ 99%]
pyscripts/test_gdal_edit.py ..............                               [ 99%]
pyscripts/test_gdal_fillnodata.py ......                                 [ 99%]
pyscripts/test_gdal_merge.py .......                                     [ 99%]
pyscripts/test_gdal_pansharpen.py ....                                   [ 99%]
pyscripts/test_gdal_polygonize.py ..........                             [ 99%]
pyscripts/test_gdal_proximity.py .....                                   [ 99%]
pyscripts/test_gdal_retile.py .............                              [ 99%]
pyscripts/test_gdal_sieve.py ....                                        [ 99%]
pyscripts/test_gdal_utils.py .............s                              [ 99%]
pyscripts/test_gdalattachpct.py ..                                       [ 99%]
pyscripts/test_gdalbuildvrtofvrt.py ...                                  [ 99%]
pyscripts/test_gdalcompare.py ..............                             [ 99%]
pyscripts/test_gdalinfo_py.py ..........                                 [ 99%]
pyscripts/test_gdallocationinfo_py.py ......                             [ 99%]
pyscripts/test_gdalmove.py ...                                           [ 99%]
pyscripts/test_ogr_layer_algebra.py .........                            [ 99%]
pyscripts/test_ogrinfo_py.py .............                               [ 99%]
pyscripts/test_ogrmerge.py ..................................            [ 99%]
pyscripts/test_osr_util.py ...                                           [ 99%]
pyscripts/test_pct.py ............                                       [ 99%]
benchmark/test_gdalwarp.py ....                                          [ 99%]
benchmark/test_gtiff.py .....................                            [ 99%]
benchmark/test_ogr2ogr.py ..                                             [ 99%]
benchmark/test_ogr_gpkg.py ..                                            [100%]

=================================== FAILURES ===================================
________________________ test_zarr_read_simple_sharding ________________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_zarr_read_simple_sharding0')

    @gdaltest.enable_exceptions()
    def test_zarr_read_simple_sharding(tmp_path):
    
        compressors = gdal.GetDriverByName("Zarr").GetMetadataItem("COMPRESSORS")
        if "zstd" not in compressors:
            pytest.skip("compressor zstd not available")
    
        ds = gdal.OpenEx(
            "data/zarr/v3/simple_sharding.zarr",
            gdal.OF_MULTIDIM_RASTER,
        )
        ar = ds.GetRootGroup().OpenMDArray("simple_sharding")
        assert ar.GetBlockSize() == [5, 6]
    
        expected = [i for i in range(24 * 26)]
    
        assert list(struct.unpack("f" * (24 * 26), ar.Read())) == expected
    
        assert list(struct.unpack("f" * (24 * 26), ar.Read())) == expected
    
        assert ar.AdviseRead() == gdal.CE_None
    
        assert list(struct.unpack("f" * (24 * 26), ar.Read())) == expected
    
        info = ar.GetRawBlockInfo([0, 0])
        assert info.GetOffset() == 0
        assert info.GetSize() == 392
        assert (
            info.GetFilename().replace("\\", "/")
            == "data/zarr/v3/simple_sharding.zarr/c/0/0"
        )
        assert "CHUNK_TYPE=INNER" in info.GetInfo()
    
        info = ar.GetRawBlockInfo([4, 0])
        assert (
            info.GetFilename().replace("\\", "/")
            == "data/zarr/v3/simple_sharding.zarr/c/2/0"
        )
    
        with pytest.raises(Exception):
            ar.GetRawBlockInfo([5, 0])
    
        shutil.copytree(
            "data/zarr/v3/simple_sharding.zarr", tmp_path / "simple_sharding.zarr"
        )
    
        # Create the tile presence cache
        def open_with_cache_tile_presence_option():
            ds = gdal.OpenEx(
                tmp_path / "simple_sharding.zarr",
                gdal.OF_MULTIDIM_RASTER,
                open_options=["CACHE_TILE_PRESENCE=YES"],
            )
            assert ds is not None
            rg = ds.GetRootGroup()
            assert rg.OpenMDArray("simple_sharding") is not None
    
        open_with_cache_tile_presence_option()
    
>       assert (
            gdal.VSIStatL(tmp_path / "simple_sharding.zarr" / "zarr.json.gmac") is not None
        )
E       AssertionError: assert None is not None
E        +  where None = <function VSIStatL at 0x7fffecacfc10>(((PosixPath('/build/pytest-of-nixbld/pytest-0/test_zarr_read_simple_sharding0') / 'simple_sharding.zarr') / 'zarr.json.gmac'))
E        +    where <function VSIStatL at 0x7fffecacfc10> = gdal.VSIStatL

/build/source/build/autotest/gdrivers/zarr_driver.py:6420: AssertionError
=============================== warnings summary ===============================
pyscripts/gdal2tiles/test_logger.py::test_gdal2tiles_logger
pyscripts/gdal2tiles/test_vsimem.py::test_gdal2tiles_vsimem
  /nix/store/6i0fmx8mll0snyvdv64qnsq6d2wdbz8k-gdal-minimal-3.13.1/lib/python3.14/site-packages/osgeo_utils/gdal2tiles.py:4749: DeprecationWarning: --legacy mode is deprecated and will be removed in GDAL 3.15. If you find yourself to need legacy mode and cannot find workarounds using 'gdal raster tile', please file a ticket at https://github.com/OSGeo/GDAL
    warnings.warn(

pyscripts/test_gdal_calc.py::test_gdal_calc_py_6
pyscripts/test_gdal_calc.py::test_gdal_calc_py_hidenodata
  /nix/store/6i0fmx8mll0snyvdv64qnsq6d2wdbz8k-gdal-minimal-3.13.1/lib/python3.14/site-packages/osgeo_utils/gdal_calc.py:613: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    myNDVs.shape = (nYValid, nXValid)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED gdrivers/zarr_driver.py::test_zarr_read_simple_sharding - AssertionError: assert None is not None
 +  where None = <function VSIStatL at 0x7fffecacfc10>(((PosixPath('/build/pytest-of-nixbld/pytest-0/test_zarr_read_simple_sharding0') / 'simple_sharding.zarr') / 'zarr.json.gmac'))
 +    where <function VSIStatL at 0x7fffecacfc10> = gdal.VSIStatL
= 1 failed, 18680 passed, 3720 skipped, 46 deselected, 5 xfailed, 4 warnings in 681.14s (0:11:21) =
100 - done
```
### Additional context

Not sure if you guys already working on this or not, but i don't find any related issues or PR that addressing this issue, so i am giving a gentle ping just in case

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260709.bede774`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/cphj8s47w8hr0c5kpfvc75pmn0lsvv8v-source`

### Notify maintainers

@dotlambda @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540609
